From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] broom: init at 0.3.0
Date: Sat, 27 Apr 2024 21:56:54 +0000
Message-ID: <306057.c2081201713@nixpkgs.nixlore.dev>
In-Reply-To: <306057@nixpkgs.nixlore.dev>
References: <306057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306057#issuecomment-2081201713
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@a-camarillo i think last thing would be to just swap the order of your 2 commits so adding yourself as a maintainer comes 1st. while it doesn't really matter, it's technically less correct & easy enough to do

in case you don't know how to do it easily, you can just `git rebase -i HEAD~2`

and then swap the order of the commits:

```
pick 4e9d5be07beb broom: init at 0.3.0
pick 43cbf30ec808 maintainers: add a-camarillo
```
to
```
pick 43cbf30ec808 maintainers: add a-camarillo
pick 4e9d5be07beb broom: init at 0.3.0
```

save force push & done

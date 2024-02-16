From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python3Packages.pyannote-audio: init at 3.1.1 (+16 Dependencies)
Date: Fri, 16 Feb 2024 17:20:24 +0000
Message-ID: <287595.c1948938670@nixpkgs.nixlore.dev>
In-Reply-To: <287595@nixpkgs.nixlore.dev>
References: <287595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287595#issuecomment-1948938670
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ehmry 

```
❯ pwd
/home/matthew/git/nixpkgs/pkgs/development/python-modules

❯ grep -ri 'maintainers; \[ ]' | wc -l
794
```

I think it's fine to leave it this way. I don't think I want to get spammed 16 times by email each time these packages get auto-updated, or asked for permission for their version bumps. 

As for fetchFromGitHub/fetchPypi, it's just a matter of how I initialised the code, but there are even more examples of this also in Nixpkgs, and unless it's going to be made a policy that we can't fetchFromGitHub, I don't think it's worth holding back a merge. Worst case scenario, it simply gets changed and the narHash remains the same.

```
grep -ri 'src = fetchFromGitHub' | wc -l
3595
```

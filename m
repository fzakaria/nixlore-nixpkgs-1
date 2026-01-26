From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.bind: Run named-checkconf on config file
Date: Mon, 26 Jan 2026 23:11:54 +0000
Message-ID: <389406.c3802198588@nixpkgs.nixlore.dev>
In-Reply-To: <389406@nixpkgs.nixlore.dev>
References: <389406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389406#issuecomment-3802198588
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing I appear to see in my logs is this:

```
usage: named-checkconf [-achijklvz] [-p [-x]] [-t directory] [named.conf]
```

I don't feel I have a strange configuration. So not sure how well this is actually working. It seems to not do anything, and I managed to break my config a few times too many already.

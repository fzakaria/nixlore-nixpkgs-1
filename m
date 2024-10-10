From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: 1.46.3 -> 2.0.0, deno_1: init at 1.46.3
Date: Thu, 10 Oct 2024 10:41:40 +0000
Message-ID: <347484.c2404737130@nixpkgs.nixlore.dev>
In-Reply-To: <347484@nixpkgs.nixlore.dev>
References: <347484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347484#issuecomment-2404737130
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks Fabian.
I've split it into 2 commits but as I've thought about it more I don't really like it.
I think I'll flip it back around so I update the original files in one commit, then in a 2nd commit add deno_1.
Then it also means there won't be a commit where `deno` is missing and probably suites better for cutting out deno_1 just before finalizing 24.11.
Then it'll be 2 commits but fit a bit better IMO.

Less important but I've also changed the dir from `v1` to `1` just to match existing ones a bit more

```
λ fd '^\d' --type d ./pkgs/by-name
./pkgs/by-name/de/deno/1/
./pkgs/by-name/gn/gnome-bluetooth/1.0/
./pkgs/by-name/gn/gnome-settings-daemon/43/
./pkgs/by-name/mu/mutter/43/
```

---

Hi David, long time no see.
Formatting should be addressed now. Just going to make the adjustments above

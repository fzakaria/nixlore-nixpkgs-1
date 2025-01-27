From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dioxus-cli: 0.6.0 -> 0.6.2
Date: Mon, 27 Jan 2025 22:32:15 +0000
Message-ID: <375874.c2617036719@nixpkgs.nixlore.dev>
In-Reply-To: <375874@nixpkgs.nixlore.dev>
References: <375874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375874#issuecomment-2617036719
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After upgrading my flake to 0.6.2 from this PR, I can no longer build the flake:

```console
  48.413s ERROR err=Other(Failed to write main executable

Caused by:
    0: I/O Error: No such file or directory (os error 2)
    1: No such file or directory (os error 2)) 
  48.414s ERROR err=Other(Failed to write main executable

Caused by:
    0: I/O Error: No such file or directory (os error 2)
    1: No such file or directory (os error 2)) 
```

Wonder if I am doing something stupid. But unfortunately those messages are remarkably unhelpful.

Will continue to investigate.

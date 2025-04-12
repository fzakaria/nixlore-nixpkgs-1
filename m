From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varia: 2025.1.24-1 -> 2025.4.22
Date: Sat, 12 Apr 2025 11:07:25 +0000
Message-ID: <397278.c2798788195@nixpkgs.nixlore.dev>
In-Reply-To: <397278@nixpkgs.nixlore.dev>
References: <397278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397278#issuecomment-2798788195
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Traceback (most recent call last):
  File "/nix/store/9496mybbl14gvwbs43519r15nhvf1nbp-varia-2025.4.3/share/varia/varia/download/thread.py", line 644, in set_failed
    if (self.download.error_code == "24"):
        ^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: 'YoutubeDL' object has no attribute 'error_code'
```

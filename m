From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.qrcode: 8.0 -> 8.2
Date: Wed, 07 May 2025 09:02:54 +0000
Message-ID: <403126.c2857761896@nixpkgs.nixlore.dev>
In-Reply-To: <403126@nixpkgs.nixlore.dev>
References: <403126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403126#issuecomment-2857761896
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With current HEAD I get 117 packages that build, and no breakages except for the four that are marked as broken:

```
--------- Report for 'x86_64-linux' ---------
4 packages marked as broken and skipped:
python312Packages.django-mailman3 python312Packages.django-mailman3.dist python313Packages.django-mailman3 python313Packages.django-mailman3.dist
```

I think is is safe to merge now, thanks for the reviews.

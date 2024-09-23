From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: remove nuget-package-hook from runtime packages
Date: Mon, 23 Sep 2024 15:42:56 +0000
Message-ID: <343978.c2368681418@nixpkgs.nixlore.dev>
In-Reply-To: <343978@nixpkgs.nixlore.dev>
References: <343978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343978#issuecomment-2368681418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff on my system:

```
nuget-package: ε → ∅
perl5.38.2-Archive-Cpio: 0.10 → ∅, -22.3 KiB
perl5.38.2-Archive-Zip: 1.68 → ∅, -219.4 KiB
perl5.38.2-SUPER: 1.20190531 → ∅, -9.3 KiB
perl5.38.2-Test-MockModule: 0.177.0 → ∅, -18.5 KiB
perl5.38.2-strip-nondeterminism: 1.13.1 → ∅, -90.1 KiB
xmlstarlet: 1.6.1 → ∅, -211.5 KiB
zip: 3.0 → ∅, -590.2 KiB
```

👍🏼 thanks

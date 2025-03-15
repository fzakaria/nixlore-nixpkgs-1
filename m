From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] restate: 1.1.6 -> 1.2.1
Date: Sat, 15 Mar 2025 22:12:16 +0000
Message-ID: <382395.c2727024147@nixpkgs.nixlore.dev>
In-Reply-To: <382395@nixpkgs.nixlore.dev>
References: <382395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382395#issuecomment-2727024147
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails with:
```
error: failed to parse test binary arguments `--skip=replicated_loglet, --skip=fast_forward_over_trim_gap`: arguments are unsupported
```
I think that you have to give the full test ids:
```
--skip=providers::local_loglet::tests::local_loglet_append_after_seal_concurrent
```
for instance.

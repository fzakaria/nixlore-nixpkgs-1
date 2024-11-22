From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] frigate: coral tpu support, audio model, nvidia ffmpeg hwaccel, other fixes
Date: Fri, 22 Nov 2024 14:58:33 +0000
Message-ID: <357717.c2493952528@nixpkgs.nixlore.dev>
In-Reply-To: <357717@nixpkgs.nixlore.dev>
References: <357717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357717#issuecomment-2493952528
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally we'd have https://github.com/NixOS/nixpkgs/issues/350162 where we could simply assert that a VAAPI driver is configured.

For now it'd be best if the option description had a `:::{.note}` that informs the user that they must ensure VAAPI works on their machine.

From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faust2jack: fix strictDeps build, magnetophonDSP.VoiceOfFaust: disable PIE hardening
Date: Fri, 28 Mar 2025 07:59:31 +0000
Message-ID: <370993.c2760485939@nixpkgs.nixlore.dev>
In-Reply-To: <370993@nixpkgs.nixlore.dev>
References: <370993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370993#issuecomment-2760485939
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's odd, this change is mostly a no-op (pie is still disabled by default).

The only real change is buildInputs -> nativeBuildInputs in VoiceOfFaust. Which seemed sensible since the faust tools were only used at build time.

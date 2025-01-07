From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faust2jack: fix strictDeps build, magnetophonDSP.VoiceOfFaust: disable PIE hardening
Date: Tue, 07 Jan 2025 09:49:01 +0000
Message-ID: <370993.c2574843490@nixpkgs.nixlore.dev>
In-Reply-To: <370993@nixpkgs.nixlore.dev>
References: <370993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370993#issuecomment-2574843490
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build of `magnetophonDSP.VoiceOfFaust` might depend on #370582 or some other PR. It works for me.

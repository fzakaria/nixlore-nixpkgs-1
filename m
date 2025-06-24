From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensnitch{,-ui,ebpf}: is very broken
Date: Tue, 24 Jun 2025 15:41:58 +0000
Message-ID: <419093.c3001007811@nixpkgs.nixlore.dev>
In-Reply-To: <419093@nixpkgs.nixlore.dev>
References: <419093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419093#issuecomment-3001007811
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I managed to make auditd plugins work (somewhat - i cheated a little). Now the next step is to apply those changes to the opensnitch test, and make audit backend work properly. Once that is done, i'll clean up my work and PR to audit.

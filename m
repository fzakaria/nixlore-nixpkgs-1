From: "Triton171" <Triton171@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add backup & restore scripts
Date: Sun, 13 Oct 2024 11:35:43 +0000
Message-ID: <278704.c2408942923@nixpkgs.nixlore.dev>
In-Reply-To: <278704@nixpkgs.nixlore.dev>
References: <278704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278704#issuecomment-2408942923
X-GitHub-Login: Triton171
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for the reviews, i finally found some time to work on them. The latest commit should implement all the suggestions except for the ones regarding `services.postgresqlBackup` / `services.mysqlBackup` (see comment above). If i missed anything, let me know.

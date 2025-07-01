From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Tue, 01 Jul 2025 12:30:10 +0000
Message-ID: <392710.c3023816227@nixpkgs.nixlore.dev>
In-Reply-To: <392710@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#issuecomment-3023816227
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Am I correct in thinking that this is the sole factor blocking an Immich update to 1.135?

@tecosaur Hasn't Immich been updated a while ago already? #417977 #418220

Immich still supports pgvecto-rs, so this is not blocking anything at the moment (except PostgreSQL 17 support, since pgvecto-rs does not support that). They will deprecate support for it soon tho, so we should migrate sooner than later

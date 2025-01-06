From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart-mail: 0.10.7 -> 0.11.1; stalwart-mail.webadmin: 0.1.20 -> 0.1.21
Date: Mon, 06 Jan 2025 22:22:31 +0000
Message-ID: <371532.c2574029895@nixpkgs.nixlore.dev>
In-Reply-To: <371532@nixpkgs.nixlore.dev>
References: <371532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371532#issuecomment-2574029895
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if i see it correctly our module breaks according https://github.com/stalwartlabs/mail-server/blob/v0.11.1/UPGRADING.md . the spam filter and webadmin has moved in configuration.

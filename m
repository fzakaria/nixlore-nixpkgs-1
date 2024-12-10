From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.elevenlabs: fix meta.changelog
Date: Tue, 10 Dec 2024 18:19:56 +0000
Message-ID: <362692.c2532548474@nixpkgs.nixlore.dev>
In-Reply-To: <362692@nixpkgs.nixlore.dev>
References: <362692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362692#issuecomment-2532548474
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we don't want to use `src.tag` then we also shouldn't use `src.rev` but that's very common. I'm happy to change it once there's consensus on removing both.

From: "KristianAN" <KristianAN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bleep: init at 0.0.7
Date: Wed, 28 Aug 2024 12:10:39 +0000
Message-ID: <321599.c2315153166@nixpkgs.nixlore.dev>
In-Reply-To: <321599@nixpkgs.nixlore.dev>
References: <321599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321599#issuecomment-2315153166
X-GitHub-Login: KristianAN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NobbZ I think everything should be in order now. The platform names I assume should be the ones defined in lib.platform.<target>, i.e. libs.platform.aarch64 which gives aarch64-darwin.

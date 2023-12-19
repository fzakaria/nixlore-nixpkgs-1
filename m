From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.path.splitStorePath`: init
Date: Tue, 19 Dec 2023 00:52:03 +0000
Message-ID: <273884.c1861926165@nixpkgs.nixlore.dev>
In-Reply-To: <273884@nixpkgs.nixlore.dev>
References: <273884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273884#issuecomment-1861926165
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I originally thought this function was necessary for https://github.com/NixOS/nixpkgs/issues/269283, but turns out it's not. While this would be ready, we shouldn't merge this if there's no use case for it. So I'll just close for now until perhaps another use case comes up.

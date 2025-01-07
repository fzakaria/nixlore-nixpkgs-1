From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd.init: set mainProgram
Date: Tue, 07 Jan 2025 09:06:55 +0000
Message-ID: <371715.r2533759862@nixpkgs.nixlore.dev>
In-Reply-To: <371715@nixpkgs.nixlore.dev>
References: <371715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371715#pullrequestreview-2533759862
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Could you reformat it with nixfmt-rfc-style? 

And just curious, why does this and other freebsd only packages use mkDerivation instead of stdenv.mkDerivation?

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>

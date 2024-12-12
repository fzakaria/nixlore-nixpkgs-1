From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapFirefox: wrapped package contains postInstall, but it's not being executed
Date: Thu, 12 Dec 2024 06:32:39 +0000
Message-ID: <364056.c2537928696@nixpkgs.nixlore.dev>
In-Reply-To: <364056@nixpkgs.nixlore.dev>
References: <364056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364056#issuecomment-2537928696
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The real problem is the wrapper uses `buildCommand`, for unknown reasons

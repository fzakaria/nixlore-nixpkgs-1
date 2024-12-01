From: "M0rganeDev" <M0rganeDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: OpenCV
Date: Sun, 01 Dec 2024 17:27:03 +0000
Message-ID: <360781.c2510094646@nixpkgs.nixlore.dev>
In-Reply-To: <360781@nixpkgs.nixlore.dev>
References: <360781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360781#issuecomment-2510094646
X-GitHub-Login: M0rganeDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved : if this happens to you (probably from upgrading from 24.05 to 24.11), rebuild your system with nixpkgs.config.cudaSupport set to false, then rebuild it with this option enabled

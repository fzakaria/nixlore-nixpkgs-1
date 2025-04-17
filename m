From: "fboundp" <fboundp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wezterm: toast notifications fail or crash on macOS
Date: Thu, 17 Apr 2025 23:37:18 +0000
Message-ID: <397866.c2814205530@nixpkgs.nixlore.dev>
In-Reply-To: <397866@nixpkgs.nixlore.dev>
References: <397866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397866#issuecomment-2814205530
X-GitHub-Login: fboundp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not a code signing issue. The WezTerm.app bundle is not valid due to the symlinks that point outside of it.

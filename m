From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-outdated: don't build for EOL sdks
Date: Mon, 02 Dec 2024 16:13:13 +0000
Message-ID: <361048.c2511983224@nixpkgs.nixlore.dev>
In-Reply-To: <361048@nixpkgs.nixlore.dev>
References: <361048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361048#issuecomment-2511983224
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, could we do this with `dotnetFlags = [ "-p:TargetFrameworks=net8.0" ];`?

From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdr10plus: init at 2.1.3
Date: Sat, 15 Mar 2025 04:45:33 +0000
Message-ID: <389935.r2687350682@nixpkgs.nixlore.dev>
In-Reply-To: <389935@nixpkgs.nixlore.dev>
References: <389935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389935#pullrequestreview-2687350682
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we can inherit `hdr10plus_tool` src here and use buildRustPackage instead of overrideAttrs here.

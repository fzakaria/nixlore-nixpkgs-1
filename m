From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z-library-desktop: init at 3.1.0
Date: Thu, 05 Jun 2025 02:24:38 +0000
Message-ID: <399610.c2942542201@nixpkgs.nixlore.dev>
In-Reply-To: <399610@nixpkgs.nixlore.dev>
References: <399610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399610#issuecomment-2942542201
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated: 2.4.1 -> 2.4.2.

Added an update script. The scripts find the latest URL of Z-Library (which is always changing) by reading from a Wikipedia article. It also makes an HTTP request to Wayback Machine to get an archive link.

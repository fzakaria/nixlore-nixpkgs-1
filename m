From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nfd
Date: Sat, 01 Feb 2025 12:41:17 +0000
Message-ID: <378280.c2628938330@nixpkgs.nixlore.dev>
In-Reply-To: <378280@nixpkgs.nixlore.dev>
References: <378280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378280#issuecomment-2628938330
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, there seems to be some incompatibility between the lib websocketpp and boost 1.87. Using boost1.86, the compilation works.

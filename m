From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.matplotlib: remove unused dependencies
Date: Wed, 09 Apr 2025 02:18:00 +0000
Message-ID: <397240.r2751874132@nixpkgs.nixlore.dev>
In-Reply-To: <397240@nixpkgs.nixlore.dev>
References: <397240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397240#pullrequestreview-2751874132
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downstream, this will cause tiny breakages of basic functionality (eps/pdf, GUI) and is just not worth it, IMO.

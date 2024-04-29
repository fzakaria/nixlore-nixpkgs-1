From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdotool: init at 0.2.1
Date: Mon, 29 Apr 2024 14:12:12 +0000
Message-ID: <307393.r2028638810@nixpkgs.nixlore.dev>
In-Reply-To: <307393@nixpkgs.nixlore.dev>
References: <307393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307393#pullrequestreview-2028638810
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the tool even have a dependency on qt or kde libraries? If not, we could just place it outside of kdePackages, as we don't really want to add new things to plasma5.

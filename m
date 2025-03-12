From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smpmgr: init at 0.11.0, python312Packages.smpclient: init at 4.4.2, python312Packages.smp: init at 3.3.1
Date: Wed, 12 Mar 2025 12:48:35 +0000
Message-ID: <389115.c2717780474@nixpkgs.nixlore.dev>
In-Reply-To: <389115@nixpkgs.nixlore.dev>
References: <389115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389115#issuecomment-2717780474
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rev that should be tag are still there

rev is now only used if you reference a commit and this helps us because there were cases which a program has only one number as the version and git confused it as a commit hash. I spotted a case like this in cockpit. This way it becomes explicit that it's a tag and this confusion can't happen.

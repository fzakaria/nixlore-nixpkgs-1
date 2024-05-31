From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoolman: init at 0.22.1
Date: Fri, 31 May 2024 13:11:08 +0000
Message-ID: <316110.c2142124747@nixpkgs.nixlore.dev>
In-Reply-To: <316110@nixpkgs.nixlore.dev>
References: <316110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316110#issuecomment-2142124747
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated src to build from master. Latest release has outdated python dependencies, while master is already fixed to work with the versions in nixpkgs. 

Only the start script seems to be still wrong, it fails to start correctly.

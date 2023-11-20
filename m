From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clamav: use StateDirectory to ensure creation
Date: Mon, 20 Nov 2023 16:14:38 +0000
Message-ID: <268506.c1819368669@nixpkgs.nixlore.dev>
In-Reply-To: <268506@nixpkgs.nixlore.dev>
References: <268506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268506#issuecomment-1819368669
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Am I understanding this correctly?
* clamav is running as root but with /var/lib/clamav owned by the clamav user (in master branch)?
* This PR changes it to run as clamav user instead of root (and systemd automatically handles the /var/lib/clamav ownership)?

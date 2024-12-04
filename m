From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] aws-signing-helper: init at 1.3.0
Date: Wed, 04 Dec 2024 22:33:30 +0000
Message-ID: <361853.r2480051803@nixpkgs.nixlore.dev>
In-Reply-To: <361853@nixpkgs.nixlore.dev>
References: <361853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361853#pullrequestreview-2480051803
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If this does refer to https://github.com/aws/roles-credential-helper, then you can add an update script in a `passthru` section so that the bot will autogenerate update commits in the future

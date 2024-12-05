From: "pandanz" <pandanz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-signing-helper: init at 1.3.0, 1.3.0 -> 1.4.0
Date: Thu, 05 Dec 2024 17:01:03 +0000
Message-ID: <361907.c2520928176@nixpkgs.nixlore.dev>
In-Reply-To: <361907@nixpkgs.nixlore.dev>
References: <361907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361907#issuecomment-2520928176
X-GitHub-Login: pandanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @steeleduncan, changes have been made. The package is called aws-signing-helper to match the command.

./aws_signing_helper credential-process \
      --certificate /path/to/certificate \
      --private-key /path/to/private-key \
      --trust-anchor-arn arn:aws:rolesanywhere:region:account:trust-anchor/TA_ID \
      --profile-arn arn:aws:rolesanywhere:region:account:profile/PROFILE_ID \
      --role-arn arn:aws:iam::account:role/role-name-with-path

From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-openssl: init at 1.2.0
Date: Wed, 03 Apr 2024 11:30:06 +0000
Message-ID: <299626.c2034324814@nixpkgs.nixlore.dev>
In-Reply-To: <299626@nixpkgs.nixlore.dev>
References: <299626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299626#issuecomment-2034324814
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please use a recursive attribute set instead of finalAttrs and reformat afterwards. See the attached patch for reference. Otherwise LGTM.

Thanks for the review :) I am wondering, why is using `finalAttrs` discouraged here? In case somebody overrides the package version, wouldnt this change be missed in the `VERSION` file?

From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedit: init at 1.2.0
Date: Wed, 11 Jun 2025 22:25:21 +0000
Message-ID: <409075.c2964443759@nixpkgs.nixlore.dev>
In-Reply-To: <409075@nixpkgs.nixlore.dev>
References: <409075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409075#issuecomment-2964443759
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/microsoft/edit/releases/tag/v1.2.0 is now released, along with these instructions (https://github.com/microsoft/edit?tab=readme-ov-file#notes-to-package-maintainers):

> The canonical executable name is "edit" and the alternative name is "msedit".
> 
> We're aware of the potential conflict of "edit" with existing commands and as such recommend naming packages and executables "msedit". Names such as "ms-edit" should be avoided. Assigning an "edit" alias is recommended if possible.

Should this go under `by-name/ms/msedit` and rename the `pname` to `msedit`?

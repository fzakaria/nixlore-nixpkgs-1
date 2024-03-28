From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: forgejo: Static File Root Path: "@data@" Is REQUIRED but not accessible.
Date: Thu, 28 Mar 2024 19:08:51 +0000
Message-ID: <299802.c2025921249@nixpkgs.nixlore.dev>
In-Reply-To: <299802@nixpkgs.nixlore.dev>
References: <299802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299802#issuecomment-2025921249
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I heard substituteInPlace has a new --replace-fail option(?). Using that should prevent silent failures like this.

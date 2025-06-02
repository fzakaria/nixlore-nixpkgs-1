From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk: pyopenssl >= 24.3.0 not supported
Date: Mon, 02 Jun 2025 19:26:51 +0000
Message-ID: <379291.c2932148595@nixpkgs.nixlore.dev>
In-Reply-To: <379291@nixpkgs.nixlore.dev>
References: <379291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379291#issuecomment-2932148595
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the issue is not fixed, i did a copy&paste error and took the pyopenssl 24.3.0 shasum, instead of the 24.2.1 one - which i just noticed because monday / first work day.

this [PR ](https://github.com/NixOS/nixpkgs/pull/413332) will fix the shasum, but now the tests are failing. I have no idea how to continue, rather than trying to revert each dependency step by step. if someone wants to go the oauth2client approach, proposals are welcome

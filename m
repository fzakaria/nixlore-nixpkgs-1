From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: don't validate redirects if none were given
Date: Thu, 21 Nov 2024 19:06:41 +0000
Message-ID: <357897.r2452395253@nixpkgs.nixlore.dev>
In-Reply-To: <357897@nixpkgs.nixlore.dev>
References: <357897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357897#pullrequestreview-2452395253
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Code LGTM.

You told me you manually tested against the Home Manager regression and that this fixes it. Cherry on top here would be a test with an invalid redirects file that is correctly ignored when not specified, but all this looks simple enough that it shouldn't be necessary.

Reviewed-by: fricklerhandwerk <fricklerhandwerk@users.noreply.github.com>

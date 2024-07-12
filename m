From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: deprecate sha256 attribute in fetchers in favor of hash = "<SRI hash>"
Date: Fri, 12 Jul 2024 02:46:21 +0000
Message-ID: <325892.c2224324046@nixpkgs.nixlore.dev>
In-Reply-To: <325892@nixpkgs.nixlore.dev>
References: <325892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325892#issuecomment-2224324046
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are many fetchers that are based on others(`fetchFromOrCz` is based on `fetchzip`, `fetchFrom9Front` is based on either `fetchurl` or `fetchgit`, etc). Will the sha256 attribute have to be deprecated in those fetchers first, or in the underlying ones?

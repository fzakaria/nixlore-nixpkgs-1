From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: steampipe
Date: Tue, 26 Mar 2024 09:16:22 +0000
Message-ID: <299117.c2019899332@nixpkgs.nixlore.dev>
In-Reply-To: <299117@nixpkgs.nixlore.dev>
References: <299117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299117#issuecomment-2019899332
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My fault, sorry. Just a question for the explanation,

> 3. Then the staging-next PR was merged with go_1_22 as default:

Should it then be supposed that a large proportion of Go packages have hash mismatches on master, but are not detected because go-modules are fixed-output derivations?

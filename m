From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] Remaining OpenSSL 1.1 dependents
Date: Wed, 02 Oct 2024 23:50:21 +0000
Message-ID: <269713.c2389992335@nixpkgs.nixlore.dev>
In-Reply-To: <269713@nixpkgs.nixlore.dev>
References: <269713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269713#issuecomment-2389992335
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a WIP PR that will remove the openssl dependency and upgrade to a newer aws-workspaces, but I think we may need some help figuring out the schema issues to get this into a mergeable state if anyone has time to look at this. https://github.com/NixOS/nixpkgs/pull/344875

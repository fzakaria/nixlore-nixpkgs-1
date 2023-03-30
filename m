From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch to a different default builder language
Date: Thu, 30 Mar 2023 22:28:11 +0000
Message-ID: <295040.c1988794370@nixpkgs.nixlore.dev>
In-Reply-To: <295040@nixpkgs.nixlore.dev>
References: <295040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295040#issuecomment-1988794370
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think more important than switching the default language is to support switching the language at all.
I think the way forward should be to have a well defined definition of what a build step is and how steps communicate with each other.
If we have well defined interfaces, then switching the language for one or more steps becomes easy and the question about the default becomes less important.

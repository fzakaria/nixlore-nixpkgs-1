From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mako: add sh to runtime PATH to enable exec functionality
Date: Wed, 21 Feb 2024 08:58:11 +0000
Message-ID: <290387.c1956175175@nixpkgs.nixlore.dev>
In-Reply-To: <290387@nixpkgs.nixlore.dev>
References: <290387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290387#issuecomment-1956175175
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build is failing. You need to add `bash` to the inputs.

From: "giomf" <giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic: allow users to exclude packages
Date: Wed, 14 May 2025 06:25:20 +0000
Message-ID: <401159.c2878834805@nixpkgs.nixlore.dev>
In-Reply-To: <401159@nixpkgs.nixlore.dev>
References: <401159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401159#issuecomment-2878834805
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That would be the wrong approach to be honest. We are not shipping a minimal window manager. We are shipping a desktop environment which is supposed to provide a more "full-er" experience.

I think thats the main point that we have to align with and I fully agree to ship it as full experience but allow to remove the core packages and printing a warning. Just as it is currently planned.

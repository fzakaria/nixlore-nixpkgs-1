From: "Dich0tomy" <Dich0tomy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppman: init at 0.5.7
Date: Wed, 26 Jun 2024 00:50:34 +0000
Message-ID: <311178.c2190308223@nixpkgs.nixlore.dev>
In-Reply-To: <311178@nixpkgs.nixlore.dev>
References: <311178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311178#issuecomment-2190308223
X-GitHub-Login: Dich0tomy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fear this won't suffice. When using the code from this page we run into a problem when doing `cppman -m true`. It tries to install the manpages globally by changing the `.manpath` file, but this file is typically managed externally through home manager. Can there be anything done about that?

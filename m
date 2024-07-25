From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_3_3: work around useSystemCoreFoundationFramework
Date: Thu, 25 Jul 2024 23:26:14 +0000
Message-ID: <330033.c2251563556@nixpkgs.nixlore.dev>
In-Reply-To: <330033@nixpkgs.nixlore.dev>
References: <330033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330033#issuecomment-2251563556
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m working on separate patches for the failures. They don’t seem to be related and are a mix of clang 16 issues and libiconv issues (probably due to splitting its outputs).

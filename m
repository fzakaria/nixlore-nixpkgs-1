From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender fails to load the ucupaint add-on due to missing 'distutils' python package.
Date: Wed, 01 Jan 2025 14:00:58 +0000
Message-ID: <327664.c2567021468@nixpkgs.nixlore.dev>
In-Reply-To: <327664@nixpkgs.nixlore.dev>
References: <327664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327664#issuecomment-2567021468
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as this should no longer be an issue since Blender now correctly uses Python 3.11 instead of 3.12, since https://github.com/NixOS/nixpkgs/pull/326044. Feel free to reopen if you believe this is in error or are still having the issue.

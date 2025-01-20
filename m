From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init-script-builder fix build
Date: Mon, 20 Jan 2025 03:01:49 +0000
Message-ID: <375160.c2601226781@nixpkgs.nixlore.dev>
In-Reply-To: <375160@nixpkgs.nixlore.dev>
References: <375160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375160#issuecomment-2601226781
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll take a look tomorrow. If there were variables which were unsubstituted, they'd fail at runtime trying to run some `@command@`.

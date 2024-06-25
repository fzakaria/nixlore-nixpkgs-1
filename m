From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abcl: fix visibility of CLASSPATH
Date: Tue, 25 Jun 2024 01:22:12 +0000
Message-ID: <321645.c2187737343@nixpkgs.nixlore.dev>
In-Reply-To: <321645@nixpkgs.nixlore.dev>
References: <321645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321645#issuecomment-2187737343
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The warning only indirectly led me to research the supported JDK for ABCL which is apparently 17 regardless of potential support of newer versions. I thought it'd be fair to default the build to the officially supported version, and allow overriding if someone wants to use the latest jdk--what do you think?

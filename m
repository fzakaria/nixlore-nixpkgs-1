From: "Jackaed" <Jackaed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenGL driver failure on unstable after update
Date: Fri, 19 Jan 2024 14:07:46 +0000
Message-ID: <281009.c1900486671@nixpkgs.nixlore.dev>
In-Reply-To: <281009@nixpkgs.nixlore.dev>
References: <281009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281009#issuecomment-1900486671
X-GitHub-Login: Jackaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I can confirm that the issue is actually not related to any Mesa updates, release "NixOS 24.05.20240114.dd5621d" uses mesa 23.3.3 (i.e. latest) and this issue does not occur in this build.

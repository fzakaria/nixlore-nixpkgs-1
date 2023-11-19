From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vulkan-validation-layers-1.3.268.0
Date: Sun, 19 Nov 2023 21:52:06 +0000
Message-ID: <268429.c1817988874@nixpkgs.nixlore.dev>
In-Reply-To: <268429@nixpkgs.nixlore.dev>
References: <268429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268429#issuecomment-1817988874
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest SDK version is 1.3.268. vulkan-utility-libraries should be rolled back to that version; we should not be packaging non-SDK versions of Vulkan SDK components, and especially not piecemeal.

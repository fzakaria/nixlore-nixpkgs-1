From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portaudio: apple-sdk migration
Date: Mon, 04 Nov 2024 15:51:29 +0000
Message-ID: <353078.c2455073089@nixpkgs.nixlore.dev>
In-Reply-To: <353078@nixpkgs.nixlore.dev>
References: <353078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353078#issuecomment-2455073089
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unlike the old SDK pattern, there’s no risk from having multiple SDKs in your inputs. In fact, the SDK is designed with that situation in mind (because it turns out that it’s impossible to avoid in the general case). If there are multiple ones (from the `stdenv`, propagation, your inputs, etc), the highest version is chosen.

So is it possible (as in the musescore case) to build a package using an old SDK and building the dependencies of it with the same old SDK?

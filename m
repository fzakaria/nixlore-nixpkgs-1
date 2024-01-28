From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] CoreFoundation: apply hook to correct platform
Date: Sun, 28 Jan 2024 22:43:34 +0000
Message-ID: <284288.c1913746242@nixpkgs.nixlore.dev>
In-Reply-To: <284288@nixpkgs.nixlore.dev>
References: <284288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284288#issuecomment-1913746242
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropping the hook is all deletions. It builds on https://github.com/NixOS/nixpkgs/pull/265102, which made darwin.CF the same as apple_sdk.frameworks.CoreFoundation except that it doesn’t have a hook, so dropping the hook only affects packages that explicitly include CoreFoundation in their build inputs. I opened https://github.com/NixOS/nixpkgs/pull/284629 for that approach.

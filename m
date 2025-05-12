From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Mon, 12 May 2025 22:09:52 +0000
Message-ID: <406531.c2874314665@nixpkgs.nixlore.dev>
In-Reply-To: <406531@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#issuecomment-2874314665
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: out-of-tree use is exactly the motivation

On 12/05/2025 21.52, Connor Baker wrote:
> ConnorBaker left a comment (NixOS/nixpkgs#406531)
>
>> There are three separate things here: data, configuration, and helper functions. I'd like to have public the data (I should push a draft today still...) and a single function: `DB -> Configuration -> PackageSet`. Wdyt?
> So long as the data and configuration are reusable in such a way that out-of-tree consumers who want to change or make new CUDA package sets can use or modify them without copy-pasting a bunch of files from Nixpkgs to their local tree, that sounds good to me!
>
--
SomeoneSerge <https://someonex.net>

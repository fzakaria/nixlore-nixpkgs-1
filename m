From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to run an empty Avalonia .NET app from source using `dotnet run`
Date: Tue, 19 Aug 2025 18:22:14 +0000
Message-ID: <350147.c3201745630@nixpkgs.nixlore.dev>
In-Reply-To: <350147@nixpkgs.nixlore.dev>
References: <350147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350147#issuecomment-3201745630
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alper-han Not really; but it would be great as an end user- I've long waited for Wayland support so I could have HiDPI support.

On the developer side though, graphical elements would still depend on components like `fontconfig`, `udev`.
For any .NET projects which use native binaries via NuGet. that will also include components such as (of course) `glibc`.

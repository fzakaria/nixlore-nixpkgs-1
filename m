From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.sdk_8_0-bin: 8.0.409 -> 8.0.410
Date: Wed, 04 Jun 2025 21:35:06 +0000
Message-ID: <412722.c2941568047@nixpkgs.nixlore.dev>
In-Reply-To: <412722@nixpkgs.nixlore.dev>
References: <412722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412722#issuecomment-2941568047
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mdarocha why did you close this?
>
>
>
> This is what I got from upstream:
>
>
>
> ```
> 
> With updated transitive MSBuild reference.
> 
> 
> 
> ----
> 
> #### AI description  (iteration 1)
> 
> #### PR Classification
> 
> Dependency update.
> 
> 
> 
> #### PR Summary
> 
> This pull request updates the dotnet-format dependency to version 8.3.626607, adjusting its version details and repository references across configuration files.
> 
> - `eng/Version.Details.xml`: Updated the dotnet-format version, SHA, and repository URI.
> 
> - `NuGet.config`: Modified the package source key and URL for dotnet-format and added a new configuration entry.
> 
> - `eng/Versions.props`: Updated the dotnet-format version property.
> 
> <!-- GitOpsUserAgent=GitOps.Apps.Server.pullrequestcopilot -->
> 
> ```
>
>
>
> https://github.com/dotnet/sdk/commit/428582f330e31a0c194993af175149f9adc6a52a
>
>
>
> This seems to move dotnet-format from github to a private repository (https://dev.azure.com/dnceng/internal/_git/dotnet-format)?

Hmm sorry, my bad, I'll verify those changes

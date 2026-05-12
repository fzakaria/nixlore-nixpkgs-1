From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] legendsviewer-next: init at 1.2.5
Date: Tue, 12 May 2026 03:41:31 +0000
Message-ID: <405918.c4427136326@nixpkgs.nixlore.dev>
In-Reply-To: <405918@nixpkgs.nixlore.dev>
References: <405918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405918#issuecomment-4427136326
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 405918`
Commit: [`f5d625e02254abfc1ec10ddc85fcd56dd7478e10`](https://github.com/NixOS/nixpkgs/commit/f5d625e02254abfc1ec10ddc85fcd56dd7478e10) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f5d625e02254abfc1ec10ddc85fcd56dd7478e10..pull/405918/head))
Merge: [`e8e84be4907dcf1032e6876d8655215f8273bd7a`](https://github.com/NixOS/nixpkgs/commit/e8e84be4907dcf1032e6876d8655215f8273bd7a)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/25704516107

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :white_check_mark: 1 package built:

- legendsviewer-next

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :white_check_mark: 1 package built:

- legendsviewer-next

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :x: 1 package failed to build:

- legendsviewer-next

---

Error logs: `aarch64-darwin`

legendsviewer-next
<pre>   at Microsoft.Extensions.Internal.ChangeCallbackRegistrar.UnsafeRegisterChangeCallback[[System.__Canon, System.Private.CoreLib, Version=10.0.0.0, Culture=neutral, PublicKeyToken=7cec85d7bea7798e]](System.Action`1&lt;System.Object&gt;, System.Object, System.Threading.CancellationToken, System.Action`1&lt;System.__Canon&gt;, System.__Canon)
   at Microsoft.Extensions.Primitives.ChangeToken+ChangeTokenRegistration`1[[System.__Canon, System.Private.CoreLib, Version=10.0.0.0, Culture=neutral, PublicKeyToken=7cec85d7bea7798e]].RegisterChangeTokenCallback(Microsoft.Extensions.Primitives.IChangeToken)
   at System.Threading.CancellationTokenSource.Register(System.Delegate, System.Object, System.Threading.SynchronizationContext, System.Threading.ExecutionContext)
   at Microsoft.Extensions.Internal.ChangeCallbackRegistrar.UnsafeRegisterChangeCallback[[System.__Canon, System.Private.CoreLib, Version=10.0.0.0, Culture=neutral, PublicKeyToken=7cec85d7bea7798e]](System.Action`1&lt;System.Object&gt;, System.Object, System.Threading.CancellationToken, System.Action`1&lt;System.__Canon&gt;, System.__Canon)
   at Microsoft.Extensions.Primitives.ChangeToken+ChangeTokenRegistration`1[[System.__Canon, System.Private.CoreLib, Version=10.0.0.0, Culture=neutral, PublicKeyToken=7cec85d7bea7798e]].RegisterChangeTokenCallback(Microsoft.Extensions.Primitives.IChangeToken)
   at Microsoft.Extensions.Primitives.ChangeToken.OnChange(System.Func`1&lt;Microsoft.Extensions.Primitives.IChangeToken&gt;, System.Action)
   at Microsoft.Extensions.Configuration.FileConfigurationProvider..ctor(Microsoft.Extensions.Configuration.FileConfigurationSource)
   at Microsoft.Extensions.Configuration.Json.JsonConfigurationSource.Build(Microsoft.Extensions.Configuration.IConfigurationBuilder)
   at Microsoft.Extensions.Configuration.ConfigurationManager.AddSource(Microsoft.Extensions.Configuration.IConfigurationSource)
   at Microsoft.Extensions.Configuration.ConfigurationManager.Microsoft.Extensions.Configuration.IConfigurationBuilder.Add(Microsoft.Extensions.Configuration.IConfigurationSource)
   at Microsoft.Extensions.Hosting.HostingHostBuilderExtensions.ApplyDefaultAppConfiguration(Microsoft.Extensions.Hosting.HostBuilderContext, Microsoft.Extensions.Configuration.IConfigurationBuilder, System.String[])
   at Microsoft.Extensions.Hosting.HostApplicationBuilder..ctor(Microsoft.Extensions.Hosting.HostApplicationBuilderSettings)
   at Microsoft.AspNetCore.Builder.WebApplicationBuilder..ctor(Microsoft.AspNetCore.Builder.WebApplicationOptions, System.Action`1&lt;Microsoft.Extensions.Hosting.IHostBuilder&gt;)
   at Microsoft.AspNetCore.Builder.WebApplication.CreateBuilder(Microsoft.AspNetCore.Builder.WebApplicationOptions)
   at LegendsViewer.Frontend.WebAppStaticServer+&lt;RunAsync&gt;d__2.MoveNext()
   at System.Runtime.CompilerServices.AsyncMethodBuilderCore.Start[[LegendsViewer.Frontend.WebAppStaticServer+&lt;RunAsync&gt;d__2, LegendsViewer.Frontend, Version=1.2.5.0, Culture=neutral, PublicKeyToken=null]](&lt;RunAsync&gt;d__2 ByRef)
   at System.Runtime.CompilerServices.AsyncTaskMethodBuilder.Start[[LegendsViewer.Frontend.WebAppStaticServer+&lt;RunAsync&gt;d__2, LegendsViewer.Frontend, Version=1.2.5.0, Culture=neutral, PublicKeyToken=null]](&lt;RunAsync&gt;d__2 ByRef)
   at LegendsViewer.Frontend.WebAppStaticServer.RunAsync()
   at LegendsViewer.Backend.Program.Main(System.String[])
/nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh: line 1:  8734 Abort trap: 6              coproc $out/bin/LegendsViewer</pre>

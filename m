From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: 3.5.1 -> 3.5.2
Date: Thu, 05 Sep 2024 18:00:10 +0000
Message-ID: <338250.c2332335065@nixpkgs.nixlore.dev>
In-Reply-To: <338250@nixpkgs.nixlore.dev>
References: <338250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338250#issuecomment-2332335065
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I got an output:
```
virtual-dom@2.1.1 ✔
Done in 0.77s.
Waiting for Redis and PostgreSQL to be ready..
psql: error: connection to server on socket "/build/.s.PGSQL.5432" failed: No such file or directory
	Is the server running locally and accepting connections on that socket?
2024-09-05 17:39:14.955 UTC [1454] LOG:  starting PostgreSQL 16.4 on aarch64-unknown-linux-gnu, compiled by gcc (GCC) 13.3.0, 64-bit
2024-09-05 17:39:14.956 UTC [1454] LOG:  listening on IPv4 address "127.0.0.1", port 5432
2024-09-05 17:39:14.959 UTC [1454] LOG:  listening on Unix socket "/build/.s.PGSQL.5432"
2024-09-05 17:39:14.965 UTC [1460] LOG:  database system was shut down at 2024-09-05 17:39:10 UTC
2024-09-05 17:39:14.970 UTC [1454] LOG:  database system is ready to accept connections
CREATE ROLE
CREATE DATABASE
CREATE EXTENSION
CREATE EXTENSION
rake aborted!
LoadError: /nix/store/cibfjk6inyr3p7s5lsfxdf41k9m3qy6k-discourse-ruby-env-3.2.5/lib/ruby/gems/3.2.0/extensions/aarch64-linux/3.2.0/mini_racer-0.8.0/mini_racer_extension.so: undefined symbol: _ZNK2v88TryCatch13HasTerminatedEv (LoadError)
/nix/store/vhknwrzmyyn1v43lgp6lxw07d99da3h6-ruby3.2-mini_racer-0.8.0/lib/ruby/gems/3.2.0/gems/mini_racer-0.8.0/lib/mini_racer.rb:14:in `load'
/nix/store/vhknwrzmyyn1v43lgp6lxw07d99da3h6-ruby3.2-mini_racer-0.8.0/lib/ruby/gems/3.2.0/gems/mini_racer-0.8.0/lib/mini_racer.rb:14:in `<main>'
/nix/store/zvqhnrlwk496dn3qz01lh20zmf8rmrfi-bundler-2.5.16/lib/ruby/gems/3.2.0/gems/bundler-2.5.16/lib/bundler/runtime.rb:60:in `require'
/nix/store/zvqhnrlwk496dn3qz01lh20zmf8rmrfi-bundler-2.5.16/lib/ruby/gems/3.2.0/gems/bundler-2.5.16/lib/bundler/runtime.rb:60:in `block (2 levels) in require'
/nix/store/zvqhnrlwk496dn3qz01lh20zmf8rmrfi-bundler-2.5.16/lib/ruby/gems/3.2.0/gems/bundler-2.5.16/lib/bundler/runtime.rb:55:in `each'
/nix/store/zvqhnrlwk496dn3qz01lh20zmf8rmrfi-bundler-2.5.16/lib/ruby/gems/3.2.0/gems/bundler-2.5.16/lib/bundler/runtime.rb:55:in `block in require'
/nix/store/zvqhnrlwk496dn3qz01lh20zmf8rmrfi-bundler-2.5.16/lib/ruby/gems/3.2.0/gems/bundler-2.5.16/lib/bundler/runtime.rb:44:in `each'
/nix/store/zvqhnrlwk496dn3qz01lh20zmf8rmrfi-bundler-2.5.16/lib/ruby/gems/3.2.0/gems/bundler-2.5.16/lib/bundler/runtime.rb:44:in `require'
/nix/store/zvqhnrlwk496dn3qz01lh20zmf8rmrfi-bundler-2.5.16/lib/ruby/gems/3.2.0/gems/bundler-2.5.16/lib/bundler.rb:212:in `require'
/build/source/config/application.rb:69:in `<top (required)>'
<internal:/nix/store/wyv90cgqcgqq8nza7pj76pyscvgca57j-ruby-3.2.4/lib/ruby/3.2.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
<internal:/nix/store/wyv90cgqcgqq8nza7pj76pyscvgca57j-ruby-3.2.4/lib/ruby/3.2.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
/build/source/Rakefile:7:in `<top (required)>'
/nix/store/cibfjk6inyr3p7s5lsfxdf41k9m3qy6k-discourse-ruby-env-3.2.5/lib/ruby/gems/3.2.0/gems/rake-13.1.0/exe/rake:27:in `<top (required)>'
/nix/store/zvqhnrlwk496dn3qz01lh20zmf8rmrfi-bundler-2.5.16/lib/ruby/gems/3.2.0/gems/bundler-2.5.16/lib/bundler/cli/exec.rb:58:in `load'
/nix/store/zvqhnrlwk496dn3qz01lh20zmf8rmrfi-bundler-2.5.16/lib/ruby/gems/3.2.0/gems/bundler-2.5.16/lib/bundler/cli/exec.rb:58:in `kernel_load'
/nix/store/zvqhnrlwk496dn3qz01lh20zmf8rmrfi-bundler-2.5.16/lib/ruby/gems/3.2.0/gems/bundler-2.5.16/lib/bundler/cli/exec.rb:23:in `run'
/nix/store/zvqhnrlwk496dn3qz01lh20zmf8rmrfi-bundler-2.5.16/lib/ruby/gems/3.2.0/gems/bundler-2.5.16/lib/bundler/cli.rb:455:in `exec'
/nix/store/zvqhnrlwk496dn3qz01lh20zmf8rmrfi-bundler-2.5.16/lib/ruby/gems/3.2.0/gems/bundler-2.5.16/lib/bundler/vendor/thor/lib/thor/command.rb:28:in `run'
/nix/store/zvqhnrlwk496dn3qz01lh20zmf8rmrfi-bundler-2.5.16/lib/ruby/gems/3.2.0/gems/bundler-2.5.16/lib/bundler/vendor/thor/lib/thor/invocation.rb:127:in `invoke_command'
/nix/store/zvqhnrlwk496dn3qz01lh20zmf8rmrfi-bundler-2.5.16/lib/ruby/gems/3.2.0/gems/bundler-2.5.16/lib/bundler/vendor/thor/lib/thor.rb:527:in `dispatch'
/nix/store/zvqhnrlwk496dn3qz01lh20zmf8rmrfi-bundler-2.5.16/lib/ruby/gems/3.2.0/gems/bundler-2.5.16/lib/bundler/cli.rb:35:in `dispatch'
/nix/store/zvqhnrlwk496dn3qz01lh20zmf8rmrfi-bundler-2.5.16/lib/ruby/gems/3.2.0/gems/bundler-2.5.16/lib/bundler/vendor/thor/lib/thor/base.rb:584:in `start'
/nix/store/zvqhnrlwk496dn3qz01lh20zmf8rmrfi-bundler-2.5.16/lib/ruby/gems/3.2.0/gems/bundler-2.5.16/lib/bundler/cli.rb:29:in `start'
/nix/store/cibfjk6inyr3p7s5lsfxdf41k9m3qy6k-discourse-ruby-env-3.2.5/lib/ruby/gems/3.2.0/gems/bundler-2.5.16/exe/bundle:28:in `block in <top (required)>'
/nix/store/zvqhnrlwk496dn3qz01lh20zmf8rmrfi-bundler-2.5.16/lib/ruby/gems/3.2.0/gems/bundler-2.5.16/lib/bundler/friendly_errors.rb:117:in `with_friendly_errors'
/nix/store/cibfjk6inyr3p7s5lsfxdf41k9m3qy6k-discourse-ruby-env-3.2.5/lib/ruby/gems/3.2.0/gems/bundler-2.5.16/exe/bundle:20:in `<top (required)>'
/nix/store/wyv90cgqcgqq8nza7pj76pyscvgca57j-ruby-3.2.4/bin/bundle:25:in `load'
/nix/store/wyv90cgqcgqq8nza7pj76pyscvgca57j-ruby-3.2.4/bin/bundle:25:in `<main>'
(See full trace by running task with --trace)
```

From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] refactorex: init at 0.1.43
Date: Thu, 13 Feb 2025 22:45:13 +0000
Message-ID: <381210.c2657865772@nixpkgs.nixlore.dev>
In-Reply-To: <381210@nixpkgs.nixlore.dev>
References: <381210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381210#issuecomment-2657865772
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> source root is typed_struct-0.3.0
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > bash: warning: setlocale: LC_ALL: cannot change locale (C.UTF-8): Bad file descriptor
       > Running phase: buildPhase
       > /nix/store/x7m765hh1m4yikg9spw18lxldddvdnd0-bash-5.2p37/bin/bash: warning: setlocale: LC_ALL: cannot change locale (C.UTF-8): Bad file descriptor
       > /nix/store/x7m765hh1m4yikg9spw18lxldddvdnd0-bash-5.2p37/bin/sh: warning: setlocale: LC_ALL: cannot change locale (C.UTF-8): Bad file descriptor
       > /nix/store/x7m765hh1m4yikg9spw18lxldddvdnd0-bash-5.2p37/bin/bash: warning: setlocale: LC_ALL: cannot change locale (C.UTF-8): Bad file descriptor
       > /nix/store/x7m765hh1m4yikg9spw18lxldddvdnd0-bash-5.2p37/bin/sh: warning: setlocale: LC_ALL: cannot change locale (C.UTF-8): Bad file descriptor
       > ** (RuntimeError) failed to start Mix.PubSub, reason: {{:shutdown, {:failed_to_start_child, Mix.PubSub.Subscriber, {%Mix.Error{message: "failed to open a TCP socket in Mix.Sync.PubSub.subscribe/1, reason: :eperm", mix: 1}, [{Mix, :raise, 2, [file: ~c"lib/mix.ex", line: 618]}, {Mix.PubSub.Subscriber, :init, 1, [file: ~c"lib/mix/pubsub/subscriber.ex", line: 21]}, {:gen_server, :init_it, 2, [file: ~c"gen_server.erl", line: 980]}, {:gen_server, :init_it, 6, [file: ~c"gen_server.erl", line: 935]}, {:proc_lib, :init_p_do_apply, 3, [file: ~c"proc_lib.erl", line: 241]}]}}}, {:child, :undefined, Mix.PubSub, {Supervisor, :start_link, [[Mix.PubSub.Subscriber], [strategy: :one_for_one, name: Mix.PubSub]]}, :permanent, false, :infinity, :supervisor, [Supervisor]}}
       >     (mix 1.18.2) lib/mix/pubsub.ex:33: Mix.PubSub.start/0
       >     (mix 1.18.2) lib/mix/tasks/deps.loadpaths.ex:45: Mix.Tasks.Deps.Loadpaths.run/1
       >     (mix 1.18.2) lib/mix/task.ex:495: anonymous fn/3 in Mix.Task.run_task/5
       >     (mix 1.18.2) lib/mix/tasks/loadpaths.ex:36: Mix.Tasks.Loadpaths.run/1
       >     (mix 1.18.2) lib/mix/task.ex:495: anonymous fn/3 in Mix.Task.run_task/5
       >     (mix 1.18.2) lib/mix/tasks/compile.ex:129: Mix.Tasks.Compile.run/1
       >     (mix 1.18.2) lib/mix/task.ex:495: anonymous fn/3 in Mix.Task.run_task/5
       >     (mix 1.18.2) lib/mix/cli.ex:107: Mix.CLI.run_task/2
```

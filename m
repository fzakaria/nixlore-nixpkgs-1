From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: disable update notification
Date: Mon, 02 Sep 2024 18:44:48 +0000
Message-ID: <338703.c2325198193@nixpkgs.nixlore.dev>
In-Reply-To: <338703@nixpkgs.nixlore.dev>
References: <338703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338703#issuecomment-2325198193
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me revisit this;

For what it's worth I tried to move my google-chrome to _unstable_ after your suggestions.
I was met with:

```console
Cannot find target for triple amdgcn-- Unable to find target for this triple (no targets are registered)
[0902/114238.556924:ERROR:process_memory_range.cc(75)] read out of range
[13620:13620:0902/114238.791972:ERROR:gpu_process_host.cc(1007)] GPU process exited unexpectedly: exit_code=139
ac: Unknown GPU, using 0 for raster_config
Cannot find target for triple amdgcn-- Unable to find target for this triple (no targets are registered)
[0902/114238.828530:ERROR:process_memory_range.cc(75)] read out of range
Created TensorFlow Lite XNNPACK delegate for CPU.
[13620:13620:0902/114239.083928:ERROR:gpu_process_host.cc(1007)] GPU process exited unexpectedly: exit_code=139
[13620:13620:0902/114239.083944:FATAL:gpu_data_manager_impl_private.cc(436)] GPU process isn't usable. Goodbye.
[0902/114239.093204:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[0902/114239.093488:ERROR:elf_dynamic_array_reader.h(64)] tag not found
[0902/114239.093497:ERROR:process_memory_range.cc(75)] read out of range
fish: Job 1, 'google-chrome-stable --disble-g…' terminated by signal SIGTRAP (Trace or breakpoint trap)
```

(google-chrome would just crash)
FWIW, this is why I try to avoid updating often especially on my daily-driver laptop.

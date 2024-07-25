From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add stdenv & CC support for Zig
Date: Thu, 25 Jul 2024 06:30:52 +0000
Message-ID: <318034.c2249559501@nixpkgs.nixlore.dev>
In-Reply-To: <318034@nixpkgs.nixlore.dev>
References: <318034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318034#issuecomment-2249559501
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
x86_64-unknown-linux-gnu-nolibc-gcc> ../../gcc-13.3.0/gcc/analyzer/diagnostic-manager.cc: In member function 'void ana::saved_diagnostic::dump_as_dot_node(pretty_printer*) const':
x86_64-unknown-linux-gnu-nolibc-gcc> ../../gcc-13.3.0/gcc/analyzer/diagnostic-manager.cc:802:28: warning: unknown conversion type character 'E' in format [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wformat=-Wformat=8;;]
x86_64-unknown-linux-gnu-nolibc-gcc>   802 |     pp_printf (pp, "var: %qE\n", m_var);
x86_64-unknown-linux-gnu-nolibc-gcc>       |                            ^
x86_64-unknown-linux-gnu-nolibc-gcc> ../../gcc-13.3.0/gcc/analyzer/diagnostic-manager.cc:802:20: warning: too many arguments for format [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wformat-extra-args-Wformat-extra-args8;;]
x86_64-unknown-linux-gnu-nolibc-gcc>   802 |     pp_printf (pp, "var: %qE\n", m_var);
x86_64-unknown-linux-gnu-nolibc-gcc>       |                    ^~~~~~~~~~~~
error: build of '/nix/store/yr237v031vhn8qwzivg4p2mjh6581nyk-llvm-18.1.8.drv' on 'ssh-ng://nixbld@fd7a:115c:a1e0::22' failed: builder for '/nix/store/yr237v031vhn8qwzivg4p2mjh6581nyk-llvm-18.1.8.drv' failed with exit code 1;
       last 25 log lines:
       > 0x87fcf9 cp_parser_declaration_seq_opt(cp_parser*)
       >         ???:0
       > 0x880196 cp_parser_namespace_definition(cp_parser*)
       >     ???:0
       > 0x880b44 cp_parser_declaration(cp_parser*, tree_node*)
       >  ???:0
       > 0x8812d9 c_parse_file()
       >         ???:0
       > 0x977021 c_common_parse_file()
       >  ???:0
       > Please submit a full bug report, with preprocessed source (by using -freport-bug).
       > Please include the complete backtrace with any bug report.
       > See <https://gcc.gnu.org/bugs/> for instructions.
       > [2359/4385] Building CXX object lib/Target/AArch64/CMakeFiles/LLVMAArch64CodeGen.dir/AArch64A57FPLoadBalancing.cpp.o
       > [2360/4385] Building CXX object lib/Target/AArch64/CMakeFiles/LLVMAArch64CodeGen.dir/GISel/AArch64PreLegalizerCombiner.cpp.o
       > [2361/4385] Building CXX object lib/Target/AArch64/CMakeFiles/LLVMAArch64CodeGen.dir/GISel/AArch64PostLegalizerCombiner.cpp.o
```

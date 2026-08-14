From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cppadcodegen: init at 2.5.0, python3Packages.pycppad: init at 1.2.4, pinocchio: add cppadcodegen support, eigenpy: clean, coal: clean
Date: Fri, 14 Aug 2026 12:13:06 +0000
Message-ID: <390728.c5293150462@nixpkgs.nixlore.dev>
In-Reply-To: <390728@nixpkgs.nixlore.dev>
References: <390728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390728#issuecomment-5293150462
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 390728`
Commit: `102fb3ed13bafb28b3f0b1a77bbbfc176e61df6a`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- aligator
- python313Packages.aligator
- python314Packages.aligator

  :white_check_mark: 25 packages built:

- coal
- cppadcodegen
- crocoddyl
- mim-solvers
- ndcurves
- pinocchio
- python313Packages.coal
- python313Packages.crocoddyl
- python313Packages.eigenpy
- python313Packages.example-robot-data
- python313Packages.mim-solvers
- python313Packages.ndcurves
- python313Packages.pinocchio
- python313Packages.pycppad
- python313Packages.tsid
- python314Packages.coal
- python314Packages.crocoddyl
- python314Packages.eigenpy
- python314Packages.example-robot-data
- python314Packages.mim-solvers
- python314Packages.ndcurves
- python314Packages.pinocchio
- python314Packages.pycppad
- python314Packages.tsid
- tsid

---

aligator
<pre>/build/source/include/aligator/utils/exceptions.hpp: In instantiation of &#x27;std::string aligator::detail::exception_msg(const char*, int, fmt::v12::format_string&lt;T ...&gt;, T&amp;&amp; ...) [with T = {}; std::string = std::__cxx11::basic_string&lt;char&gt;; fmt::v12::format_string&lt;T ...&gt; = fmt::v12::fstring&lt;&gt;]&#x27;:
/build/source/include/aligator/core/traj-opt-problem.hpp:168:7:   required from &#x27;aligator::TrajOptProblemTpl&lt;Scalar&gt;::ConstVectorRef aligator::TrajOptProblemTpl&lt;Scalar&gt;::getInitState() const [with _Scalar = double; ConstVectorRef = Eigen::Ref&lt;const Eigen::Matrix&lt;double, -1, 1&gt; &gt;]&#x27;
    9 |       ::aligator::detail::exception_msg(__FILE__, __LINE__, __VA_ARGS__))
      |       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/src/core/traj-opt-problem.cpp:9:17:   required from here
    9 | template struct TrajOptProblemTpl&lt;context::Scalar&gt;;
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/include/aligator/utils/exceptions.hpp:41:47: warning: &#x27;fmt::v12::fstring&lt;T&gt;::operator const fmt::v12::string_view&amp;() const [with T = {}; fmt::v12::string_view = fmt::v12::basic_string_view&lt;char&gt;]&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   41 |   return exception_msg_impl(filename, lineno, fstr,
      |                                               ^~~~
In file included from /nix/store/sjlqnf8xh3y1ckrqmimjf2svk5syw3ml-fmt-12.2.0-dev/include/fmt/core.h:8,
                 from /build/source/include/aligator/utils/exceptions.hpp:5:
/nix/store/sjlqnf8xh3y1ckrqmimjf2svk5syw3ml-fmt-12.2.0-dev/include/fmt/base.h:2728:18: note: declared here
 2728 |   FMT_DEPRECATED operator const string_view&amp;() const { return str; }
      |                  ^~~~~~~~
make[2]: *** [CMakeFiles/aligator.dir/build.make:205: CMakeFiles/aligator.dir/src/core/history-callback.cpp.o] Error 1
make[2]: *** [CMakeFiles/aligator.dir/build.make:247: CMakeFiles/aligator.dir/src/core/stage-model.cpp.o] Error 1
make[2]: *** [CMakeFiles/aligator.dir/build.make:275: CMakeFiles/aligator.dir/src/core/traj-opt-problem.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:2667: CMakeFiles/aligator.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

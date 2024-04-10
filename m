From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: 2.11.0 -> 2.12.3
Date: Wed, 10 Apr 2024 14:04:28 +0000
Message-ID: <302907.c2047642534@nixpkgs.nixlore.dev>
In-Reply-To: <302907@nixpkgs.nixlore.dev>
References: <302907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302907#issuecomment-2047642534
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when enabling cuda, I get 
```
       > -- Detecting CXX compile features - done
       > -- Could NOT find Git (missing: GIT_EXECUTABLE)
       > -- Performing Test CMAKE_HAVE_LIBC_PTHREAD
       > -- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
       > -- Found Threads: TRUE
       > CMake Warning at CMakeLists.txt:297 (message):
       >   WHISPER_CUBLAS is deprecated and will be removed in the future.
       >
       >   Use WHISPER_CUDA instead
       >
       > 

```
in the logs.

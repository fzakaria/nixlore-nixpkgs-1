From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel_6: `MODULE.bazel.lock` file is empty
Date: Tue, 12 Dec 2023 08:27:37 +0000
Message-ID: <273500.c1851517203@nixpkgs.nixlore.dev>
In-Reply-To: <273500@nixpkgs.nixlore.dev>
References: <273500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273500#issuecomment-1851517203
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comparing the server.jar from an official bindist and the bazel_6 package, it is apparent that the package one is missing all the gson type adapter classes:
```
com/google/devtools/build/lib/bazel/bzlmod/AttributeValues_GsonTypeAdapter.class
com/google/devtools/build/lib/bazel/bzlmod/BazelLockFileValue_GsonTypeAdapter.class
com/google/devtools/build/lib/bazel/bzlmod/BzlmodFlagsAndEnvVars_GsonTypeAdapter.class
com/google/devtools/build/lib/bazel/bzlmod/GsonTypeAdapterUtil_RootModuleFileEscapingLocation_GsonTypeAdapter.class
com/google/devtools/build/lib/bazel/bzlmod/InterimModule_GsonTypeAdapter.class
com/google/devtools/build/lib/bazel/bzlmod/LockFileModuleExtension_GsonTypeAdapter.class
com/google/devtools/build/lib/bazel/bzlmod/ModuleExtensionEvalFactors_GsonTypeAdapter.class
com/google/devtools/build/lib/bazel/bzlmod/ModuleExtensionMetadata_GsonTypeAdapter.class
com/google/devtools/build/lib/bazel/bzlmod/ModuleExtensionUsage_GsonTypeAdapter.class
com/google/devtools/build/lib/bazel/bzlmod/Module_GsonTypeAdapter.class
com/google/devtools/build/lib/bazel/bzlmod/RepoSpec_GsonTypeAdapter.class
com/google/devtools/build/lib/bazel/bzlmod/Tag_GsonTypeAdapter.class
```

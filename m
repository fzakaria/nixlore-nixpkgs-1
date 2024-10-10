From: "tteg33" <tteg33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cura error: ModuleNotFoundError: No module named 'distutils'
Date: Thu, 10 Oct 2024 16:02:42 +0000
Message-ID: <347764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347764
X-GitHub-Login: tteg33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
cura on nixpkgs fail to build
### Steps To Reproduce
Steps to reproduce the behavior:
nix-shell -p cura

### Expected behavior
A clear and concise description of what you expected to happen.
cura builds and installs

### Terminal Output：

these 6 derivations will be built:
  /nix/store/00r42n3632j490w4kajq2gczjgbmyf2c-python3.12-pynest2d-4.12.0.drv
  /nix/store/jaqhbinbgnbz13n1dx4zcc89nyqbp7as-python3.12-libarcus-4.12.0.drv
  /nix/store/8ap56635p02ybnslswiwxagjnyc9bqqj-python3.12-uranium-4.12.0.drv
  /nix/store/a9fyfas51aylzr0ccbyd390qlw292639-curaengine-4.13.1.drv
  /nix/store/rqsg73ddqqxsdb9j1vaxnx9y5s0lgpxb-python3.12-libsavitar-4.12.0.drv
  /nix/store/mm18c7wqg0vx0vlxzg7hznsxcz680qi7-cura-4.13.1.drv
building '/nix/store/rqsg73ddqqxsdb9j1vaxnx9y5s0lgpxb-python3.12-libsavitar-4.12.0.drv'...
building '/nix/store/00r42n3632j490w4kajq2gczjgbmyf2c-python3.12-pynest2d-4.12.0.drv'...
building '/nix/store/jaqhbinbgnbz13n1dx4zcc89nyqbp7as-python3.12-libarcus-4.12.0.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Running phase: unpackPhase
unpacking source archive /nix/store/1qbqswyfkxq5hqvrx5gbn0idf486gcil-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/test_model.xml
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: unpackPhase
unpacking source archive /nix/store/zfcn8d56b708kl7h1krv19z9kn4ilvyd-source
Running phase: configurePhase
source root is source
Running phase: unpackPhase
fixing cmake files...
unpacking source archive /nix/store/9zjqvx06j4zaw3anhan8cga1ywpwpmmd-source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/src/String.sip
Running phase: patchPhase
source root is source
Running phase: updateAutotoolsGnuConfigScriptsPhase
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/src/WireMessage_p.h
Running phase: patchPhase
applying patch /nix/store/gxw3pnlp05x7xa2rz4f0l0ryyq1n1kjn-0001-fix-protobuf-deprecated.patch
Running phase: configurePhase
patching file src/Socket_p.h
fixing cmake files...
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/5k4k0mb1mxcgswbvrrsaj7l5wjma7zgm-python3.12-libsavitar-4.12.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/5k4k0mb1mxcgswbvrrsaj7l5wjma7zgm-python3.12-libsavitar-4.12.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/5k4k0mb1mxcgswbvrrsaj7l5wjma7zgm-python3.12-libsavitar-4.12.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/5k4k0mb1mxcgswbvrrsaj7l5wjma7zgm-python3.12-libsavitar-4.12.0/share/doc/savitar -DCMAKE_INSTALL_INFODIR=/nix/store/5k4k0mb1mxcgswbvrrsaj7l5wjma7zgm-python3.12-libsavitar-4.12.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/5k4k0mb1mxcgswbvrrsaj7l5wjma7zgm-python3.12-libsavitar-4.12.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/5k4k0mb1mxcgswbvrrsaj7l5wjma7zgm-python3.12-libsavitar-4.12.0/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/5k4k0mb1mxcgswbvrrsaj7l5wjma7zgm-python3.12-libsavitar-4.12.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/5k4k0mb1mxcgswbvrrsaj7l5wjma7zgm-python3.12-libsavitar-4.12.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/5k4k0mb1mxcgswbvrrsaj7l5wjma7zgm-python3.12-libsavitar-4.12.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/5k4k0mb1mxcgswbvrrsaj7l5wjma7zgm-python3.12-libsavitar-4.12.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/zznja5f8v3jafffyah1rk46vpfcn38dv-gcc-wrapper-13.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/zznja5f8v3jafffyah1rk46vpfcn38dv-gcc-wrapper-13.3.0/bin/ranlib -DCMAKE_AR=/nix/store/zznja5f8v3jafffyah1rk46vpfcn38dv-gcc-wrapper-13.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/5k4k0mb1mxcgswbvrrsaj7l5wjma7zgm-python3.12-libsavitar-4.12.0
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/sqq8vddcsylg2lqi8wnrmc7brx9yy8w3-python3.12-pynest2d-4.12.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/sqq8vddcsylg2lqi8wnrmc7brx9yy8w3-python3.12-pynest2d-4.12.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/sqq8vddcsylg2lqi8wnrmc7brx9yy8w3-python3.12-pynest2d-4.12.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/sqq8vddcsylg2lqi8wnrmc7brx9yy8w3-python3.12-pynest2d-4.12.0/share/doc/pynest2d -DCMAKE_INSTALL_INFODIR=/nix/store/sqq8vddcsylg2lqi8wnrmc7brx9yy8w3-python3.12-pynest2d-4.12.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/sqq8vddcsylg2lqi8wnrmc7brx9yy8w3-python3.12-pynest2d-4.12.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/sqq8vddcsylg2lqi8wnrmc7brx9yy8w3-python3.12-pynest2d-4.12.0/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/sqq8vddcsylg2lqi8wnrmc7brx9yy8w3-python3.12-pynest2d-4.12.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/sqq8vddcsylg2lqi8wnrmc7brx9yy8w3-python3.12-pynest2d-4.12.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/sqq8vddcsylg2lqi8wnrmc7brx9yy8w3-python3.12-pynest2d-4.12.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/sqq8vddcsylg2lqi8wnrmc7brx9yy8w3-python3.12-pynest2d-4.12.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/zznja5f8v3jafffyah1rk46vpfcn38dv-gcc-wrapper-13.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/zznja5f8v3jafffyah1rk46vpfcn38dv-gcc-wrapper-13.3.0/bin/ranlib -DCMAKE_AR=/nix/store/zznja5f8v3jafffyah1rk46vpfcn38dv-gcc-wrapper-13.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/sqq8vddcsylg2lqi8wnrmc7brx9yy8w3-python3.12-pynest2d-4.12.0
CMake Warning (dev) at CMakeLists.txt:1 (project):
  cmake_minimum_required() should be called prior to this top-level project()
  call.  Please see the cmake-commands(7) manual for usage documentation of
  both commands.
This warning is for project developers.  Use -Wno-dev to suppress it.

cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/r4nd7rc1b7x48wgmif78w8ihsnnz0j53-python3.12-libarcus-4.12.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/r4nd7rc1b7x48wgmif78w8ihsnnz0j53-python3.12-libarcus-4.12.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/r4nd7rc1b7x48wgmif78w8ihsnnz0j53-python3.12-libarcus-4.12.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/r4nd7rc1b7x48wgmif78w8ihsnnz0j53-python3.12-libarcus-4.12.0/share/doc/arcus -DCMAKE_INSTALL_INFODIR=/nix/store/r4nd7rc1b7x48wgmif78w8ihsnnz0j53-python3.12-libarcus-4.12.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/r4nd7rc1b7x48wgmif78w8ihsnnz0j53-python3.12-libarcus-4.12.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/r4nd7rc1b7x48wgmif78w8ihsnnz0j53-python3.12-libarcus-4.12.0/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/r4nd7rc1b7x48wgmif78w8ihsnnz0j53-python3.12-libarcus-4.12.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/r4nd7rc1b7x48wgmif78w8ihsnnz0j53-python3.12-libarcus-4.12.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/r4nd7rc1b7x48wgmif78w8ihsnnz0j53-python3.12-libarcus-4.12.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/r4nd7rc1b7x48wgmif78w8ihsnnz0j53-python3.12-libarcus-4.12.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/zznja5f8v3jafffyah1rk46vpfcn38dv-gcc-wrapper-13.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/zznja5f8v3jafffyah1rk46vpfcn38dv-gcc-wrapper-13.3.0/bin/ranlib -DCMAKE_AR=/nix/store/zznja5f8v3jafffyah1rk46vpfcn38dv-gcc-wrapper-13.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/r4nd7rc1b7x48wgmif78w8ihsnnz0j53-python3.12-libarcus-4.12.0
CMake Warning (dev) at CMakeLists.txt:4 (project):
  cmake_minimum_required() should be called prior to this top-level project()
  call.  Please see the cmake-commands(7) manual for usage documentation of
  both commands.
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at CMakeLists.txt:1 (project):
  cmake_minimum_required() should be called prior to this top-level project()
  call.  Please see the cmake-commands(7) manual for usage documentation of
  both commands.
This warning is for project developers.  Use -Wno-dev to suppress it.

-- The C compiler identification is GNU 13.3.0
-- The C compiler identification is GNU 13.3.0
-- The C compiler identification is GNU 13.3.0
-- The CXX compiler identification is GNU 13.3.0
-- Detecting C compiler ABI info
-- The CXX compiler identification is GNU 13.3.0
-- Detecting C compiler ABI info
-- The CXX compiler identification is GNU 13.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/zznja5f8v3jafffyah1rk46vpfcn38dv-gcc-wrapper-13.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Check for working C compiler: /nix/store/zznja5f8v3jafffyah1rk46vpfcn38dv-gcc-wrapper-13.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/zznja5f8v3jafffyah1rk46vpfcn38dv-gcc-wrapper-13.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/zznja5f8v3jafffyah1rk46vpfcn38dv-gcc-wrapper-13.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Detecting CXX compiler ABI info - done
CMake Deprecation Warning at pugixml/CMakeLists.txt:3 (cmake_minimum_required):
  Compatibility with CMake < 3.5 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value or use a ...<max> suffix to tell
  CMake that the project does not need compatibility with older versions.

-- Check for working CXX compiler: /nix/store/zznja5f8v3jafffyah1rk46vpfcn38dv-gcc-wrapper-13.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/zznja5f8v3jafffyah1rk46vpfcn38dv-gcc-wrapper-13.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found Protobuf: /nix/store/4p7dyslavx8yllsr7k15q9vmdzi14fmk-protobuf-21.12/lib/libprotobuf.so (found suitable version "3.21.12", minimum required is "3.0.0")
-- Found Python3: /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12 (found suitable version "3.12.5", minimum required is "3.4") found components: Interpreter Development Development.Module Development.Embed
CMake Warning (dev) at cmake/FindSIP.cmake:29 (find_package):
  Policy CMP0148 is not set: The FindPythonInterp and FindPythonLibs modules
  are removed.  Run "cmake --help-policy CMP0148" for policy details.  Use
  the cmake_policy command to set the policy and suppress this warning.

Call Stack (most recent call first):
  CMakeLists.txt:36 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found Python3: /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3.12 (found suitable version "3.12.5", minimum required is "3.5") found components: Interpreter Development Development.Module Development.Embed
CMake Warning (dev) at cmake/FindSIP.cmake:26 (find_package):
  Policy CMP0148 is not set: The FindPythonInterp and FindPythonLibs modules
  are removed.  Run "cmake --help-policy CMP0148" for policy details.  Use
  the cmake_policy command to set the policy and suppress this warning.

Call Stack (most recent call first):
  CMakeLists.txt:23 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found PythonInterp: /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3 (found suitable version "3.12.5", minimum required is "3.5")
CMake Warning (dev) at cmake/FindSIP.cmake:30 (find_package):
  Policy CMP0148 is not set: The FindPythonInterp and FindPythonLibs modules
  are removed.  Run "cmake --help-policy CMP0148" for policy details.  Use
  the cmake_policy command to set the policy and suppress this warning.

Call Stack (most recent call first):
  CMakeLists.txt:36 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found PythonLibs: /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so (found suitable version "3.12.5", minimum required is "3.5")
-- Found PythonInterp: /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/bin/python3 (found suitable version "3.12.5", minimum required is "3.5")
CMake Warning (dev) at cmake/FindSIP.cmake:27 (find_package):
  Policy CMP0148 is not set: The FindPythonInterp and FindPythonLibs modules
  are removed.  Run "cmake --help-policy CMP0148" for policy details.  Use
  the cmake_policy command to set the policy and suppress this warning.

Call Stack (most recent call first):
  CMakeLists.txt:23 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found PythonLibs: /nix/store/h3i0acpmr8mrjx07519xxmidv8mpax4y-python3-3.12.5/lib/libpython3.12.so (found suitable version "3.12.5", minimum required is "3.5")
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'distutils'
CMake Error at cmake/FindSIP.cmake:47 (message):
  Failed to get Python3_SITELIB.  Error:
Call Stack (most recent call first):
  CMakeLists.txt:36 (find_package)

-- Configuring incomplete, errors occurred!
error: builder for '/nix/store/rqsg73ddqqxsdb9j1vaxnx9y5s0lgpxb-python3.12-libsavitar-4.12.0.drv' failed with exit code 1;
       last 10 log lines:
       > Traceback (most recent call last):
       >   File "<string>", line 1, in <module>
       > ModuleNotFoundError: No module named 'distutils'
       > CMake Error at cmake/FindSIP.cmake:47 (message):
       >   Failed to get Python3_SITELIB.  Error:
       > Call Stack (most recent call first):
       >   CMakeLists.txt:36 (find_package)
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/rqsg73ddqqxsdb9j1vaxnx9y5s0lgpxb-python3.12-libsavitar-4.12.0.drv'.
error: 1 dependencies of derivation '/nix/store/mm18c7wqg0vx0vlxzg7hznsxcz680qi7-cura-4.13.1.drv' failed to build

### Notify maintainers
@abbradar <[ab@fmap.me](mailto:ab@fmap.me)>
@gebner <[gebner@gebner.org](mailto:gebner@gebner.org)>

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347764
